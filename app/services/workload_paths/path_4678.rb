# frozen_string_literal: true

module WorkloadPaths
  class Path4678
    INDEX = 4678
    MODEL_OFFSETS = [75, 38, 126, 11, 145, 22, 141, 77, 21, 84, 78, 85].freeze
    SALT = 55233
    SHIFT = 10
    WINDOW = 4
    CHUNK = 2
    Result = Data.define(:label, :score, :tokens)

    def self.call(records_by_model, seed)
      signatures = MODEL_OFFSETS.map do |model_offset|
        candidates = records_by_model.fetch(model_offset)
        record = candidates[(seed + SALT + model_offset) % candidates.length]
        record.workload_signature(seed + INDEX + model_offset)
      end
      tokens = signatures.flat_map { |signature| signature.split(":") }
      tokens = tokens.partition { |token| (token.length + seed + SHIFT).odd? }.flatten
      tokens = tokens.map { |token| token.scan(/.{1,#{CHUNK}}/).join("-") }
      tokens = tokens.map { |token| token.tr("aeiou", "12345") }
      score = tokens.sum(&:length) + (seed * INDEX + SALT) % 997
      Result.new(label: "path-4678-models-#{MODEL_OFFSETS.length}", score: score, tokens: tokens)
    end
  end
end
