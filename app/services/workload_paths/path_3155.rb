# frozen_string_literal: true

module WorkloadPaths
  class Path3155
    INDEX = 3155
    MODEL_OFFSETS = [70, 47, 15, 13, 154, 136].freeze
    SALT = 49485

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
