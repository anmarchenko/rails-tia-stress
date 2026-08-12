# frozen_string_literal: true

module WorkloadPaths
  class Path3183
    INDEX = 3183
    MODEL_OFFSETS = [179, 113, 64, 6, 122, 97, 117, 121, 182, 66, 138, 77].freeze
    SALT = 76832
    SHIFT = 16
    WINDOW = 5
    CHUNK = 2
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
      Result.new(label: "path-3183-models-#{MODEL_OFFSETS.length}", score: score, tokens: tokens)
    end
  end
end
