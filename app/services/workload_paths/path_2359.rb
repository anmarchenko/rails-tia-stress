# frozen_string_literal: true

module WorkloadPaths
  class Path2359
    INDEX = 2359
    MODEL_OFFSETS = [174, 22, 55, 44, 164, 54, 158, 131].freeze
    SALT = 40678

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
