# frozen_string_literal: true

module WorkloadPaths
  class Path4052
    INDEX = 4052
    MODEL_OFFSETS = [86, 5, 113, 4, 51, 14, 2, 101, 81, 198, 48, 47].freeze
    SALT = 14359
    SHIFT = 5
    WINDOW = 4
    CHUNK = 5
    Result = Data.define(:label, :score, :tokens)

    def self.call(records_by_model, seed)
      signatures = MODEL_OFFSETS.map do |model_offset|
        candidates = records_by_model.fetch(model_offset)
        record = candidates[(seed + SALT + model_offset) % candidates.length]
        record.workload_signature(seed + INDEX + model_offset)
      end
      tokens = signatures.flat_map { |signature| signature.split(":") }
      tokens = tokens.map { |token| token.scan(/.{1,#{CHUNK}}/).join("-") }
      tokens = tokens.rotate((seed + SHIFT) % tokens.length)
      tokens = tokens.partition { |token| (token.length + seed + SHIFT).odd? }.flatten
      tokens = tokens.map { |token| token.tr("aeiou", "12345") }
      score = tokens.sum(&:length) + (seed * INDEX + SALT) % 997
      Result.new(label: "path-4052-models-#{MODEL_OFFSETS.length}", score: score, tokens: tokens)
    end
  end
end
