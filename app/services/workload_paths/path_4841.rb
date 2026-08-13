# frozen_string_literal: true

module WorkloadPaths
  class Path4841
    INDEX = 4841
    MODEL_OFFSETS = [25, 78, 40, 35, 194, 27, 105, 149, 29, 117, 138, 136].freeze
    SALT = 13844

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
