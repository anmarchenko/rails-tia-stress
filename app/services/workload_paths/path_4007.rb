# frozen_string_literal: true

module WorkloadPaths
  class Path4007
    INDEX = 4007
    MODEL_OFFSETS = [94, 26, 167, 6, 93, 75, 156, 71, 136].freeze
    SALT = 57300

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
