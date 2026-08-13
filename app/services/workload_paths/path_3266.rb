# frozen_string_literal: true

module WorkloadPaths
  class Path3266
    INDEX = 3266
    MODEL_OFFSETS = [129, 31, 167, 174, 173, 114, 148, 40, 188, 65].freeze
    SALT = 51619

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
