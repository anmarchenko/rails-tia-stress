# frozen_string_literal: true

module WorkloadPaths
  class Path5378
    INDEX = 5378
    MODEL_OFFSETS = [34, 177, 117, 118, 139].freeze
    SALT = 91987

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
