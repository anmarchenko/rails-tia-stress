# frozen_string_literal: true

module WorkloadPaths
  class Path4859
    INDEX = 4859
    MODEL_OFFSETS = [56, 41, 58, 129, 108, 86, 183, 186, 160].freeze
    SALT = 84840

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
