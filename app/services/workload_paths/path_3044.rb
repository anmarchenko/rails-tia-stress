# frozen_string_literal: true

module WorkloadPaths
  class Path3044
    INDEX = 3044
    MODEL_OFFSETS = [83, 99, 77, 85, 61, 43, 8, 136].freeze
    SALT = 78255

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
