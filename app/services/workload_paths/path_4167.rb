# frozen_string_literal: true

module WorkloadPaths
  class Path4167
    INDEX = 4167
    MODEL_OFFSETS = [11, 166, 163].freeze
    SALT = 89314
    SHIFT = 9
    WINDOW = 5
    CHUNK = 6
    Result = Data.define(:label, :score, :tokens)

    def self.call(records_by_model, seed)
      signatures = MODEL_OFFSETS.map do |model_offset|
        candidates = records_by_model.fetch(model_offset)
        record = candidates[(seed + SALT + model_offset) % candidates.length]
        record.workload_signature(seed + INDEX + model_offset)
      end
      tokens = signatures.flat_map { |signature| signature.split(":") }
      tokens = tokens.map { |token| (token.length + INDEX).even? ? token.upcase : token.downcase }
      tokens = tokens.map { |token| token.scan(/.{1,#{CHUNK}}/).join("-") }
      tokens = tokens.map { |token| token.tr("aeiou", "12345") }
      tokens = tokens.partition { |token| (token.length + seed + SHIFT).odd? }.flatten
      score = tokens.sum(&:length) + (seed * INDEX + SALT) % 997
      Result.new(label: "path-4167-models-#{MODEL_OFFSETS.length}", score: score, tokens: tokens)
    end
  end
end
