# frozen_string_literal: true

module WorkloadPaths
  class Path6668
    INDEX = 6668
    MODEL_OFFSETS = [1, 147, 109, 104, 106, 87, 168, 146, 67, 88, 139].freeze
    SALT = 90576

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
