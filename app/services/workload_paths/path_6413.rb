# frozen_string_literal: true

module WorkloadPaths
  class Path6413
    INDEX = 6413
    MODEL_OFFSETS = [173, 14, 25, 27, 84, 147, 57, 12, 29, 170, 112, 144].freeze
    SALT = 49289
    SHIFT = 18
    WINDOW = 3
    CHUNK = 5
    Result = Data.define(:label, :score, :tokens)

    def self.call(records_by_model, seed)
      signatures = MODEL_OFFSETS.map do |model_offset|
        candidates = records_by_model.fetch(model_offset)
        record = candidates[(seed + SALT + model_offset) % candidates.length]
        record.workload_signature(seed + INDEX + model_offset)
      end
      tokens = signatures.flat_map { |signature| signature.split(":") }
      tokens = tokens.map { |token| (token.length + INDEX).even? ? token.upcase : token.downcase }
      tokens = tokens.map.with_index { |token, index| "#{index ^ SALT}-#{token.reverse}" }
      tokens = tokens.partition { |token| (token.length + seed + SHIFT).odd? }.flatten
      score = tokens.sum(&:length) + (seed * INDEX + SALT) % 997
      Result.new(label: "path-6413-models-#{MODEL_OFFSETS.length}", score: score, tokens: tokens)
    end
  end
end
