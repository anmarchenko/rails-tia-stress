# frozen_string_literal: true

module WorkloadPaths
  class Path1494
    INDEX = 1494
    MODEL_OFFSETS = [191, 2, 62, 51, 91, 72, 150, 93, 182, 124, 66, 47].freeze
    SALT = 72120
    SHIFT = 6
    WINDOW = 3
    CHUNK = 3
    Result = Data.define(:label, :score, :tokens)

    def self.call(records_by_model, seed)
      signatures = MODEL_OFFSETS.map do |model_offset|
        candidates = records_by_model.fetch(model_offset)
        record = candidates[(seed + SALT + model_offset) % candidates.length]
        record.workload_signature(seed + INDEX + model_offset)
      end
      tokens = signatures.flat_map { |signature| signature.split(":") }
      tokens = tokens.map.with_index { |token, index| "#{index ^ SALT}-#{token.reverse}" }
      tokens = tokens.map { |token| token.scan(/.{1,#{CHUNK}}/).join("-") }
      tokens = tokens.map { |token| (token.length + INDEX).even? ? token.upcase : token.downcase }
      score = tokens.sum(&:length) + (seed * INDEX + SALT) % 997
      Result.new(label: "path-1494-models-#{MODEL_OFFSETS.length}", score: score, tokens: tokens)
    end
  end
end
