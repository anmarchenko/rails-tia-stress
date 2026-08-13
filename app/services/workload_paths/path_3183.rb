# frozen_string_literal: true

module WorkloadPaths
  class Path3183
    INDEX = 3183
    MODEL_OFFSETS = [179, 113, 64, 6, 122, 97, 117, 121, 182, 66, 138, 77].freeze
    SALT = 76832

    def self.call(records_by_model, seed)
      score = MODEL_OFFSETS.sum do |model_offset|
        candidates = records_by_model.fetch(model_offset)
        record = candidates[(seed + SALT + model_offset) % candidates.length]
        record.sequence + record.name.length + record.category.length
      end
      score + (seed * INDEX + SALT) % 997
    end

  end
end
