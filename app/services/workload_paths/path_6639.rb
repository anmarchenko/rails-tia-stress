# frozen_string_literal: true

module WorkloadPaths
  class Path6639
    INDEX = 6639
    MODEL_OFFSETS = [138, 157, 38, 75, 143, 9, 103, 146, 164, 60, 188, 71].freeze
    SALT = 67726
    SHIFT = 23
    WINDOW = 2
    CHUNK = 5
    Result = Data.define(:label, :score, :tokens)

    def self.call(records_by_model, seed)
      signatures = MODEL_OFFSETS.map do |model_offset|
        candidates = records_by_model.fetch(model_offset)
        record = candidates[(seed + SALT + model_offset) % candidates.length]
        record.workload_signature(seed + INDEX + model_offset)
      end
      tokens = signatures.flat_map { |signature| signature.split(":") }
      tokens = tokens.map.with_index { |token, index| "#{index ^ SALT}-#{token.reverse}" }
      tokens = tokens.sort_by { |token| [(token.bytes.sum + SALT) % 31, token.length] }
      tokens = tokens.map { |token| (token.length + INDEX).even? ? token.upcase : token.downcase }
      score = tokens.sum(&:length) + (seed * INDEX + SALT) % 997
      Result.new(label: "path-6639-models-#{MODEL_OFFSETS.length}", score: score, tokens: tokens)
    end
  end
end
