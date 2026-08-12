# frozen_string_literal: true

module WorkloadPaths
  class Path6165
    INDEX = 6165
    MODEL_OFFSETS = [165, 131, 58, 117, 55, 166, 153, 164, 65, 28, 21, 1].freeze
    SALT = 51281
    SHIFT = 15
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
      tokens = tokens.sort_by { |token| [(token.bytes.sum + SALT) % 31, token.length] }
      tokens = tokens.map { |token| (token.length + INDEX).even? ? token.upcase : token.downcase }
      tokens = tokens.map.with_index { |token, index| "#{index ^ SALT}-#{token.reverse}" }
      score = tokens.sum(&:length) + (seed * INDEX + SALT) % 997
      Result.new(label: "path-6165-models-#{MODEL_OFFSETS.length}", score: score, tokens: tokens)
    end
  end
end
