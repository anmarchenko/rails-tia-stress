# frozen_string_literal: true

module WorkloadPaths
  class Path0882
    INDEX = 882
    MODEL_OFFSETS = [150, 191, 164, 30, 104, 156, 114, 81].freeze
    SALT = 13558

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
