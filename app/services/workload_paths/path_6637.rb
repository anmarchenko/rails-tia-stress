# frozen_string_literal: true

module WorkloadPaths
  class Path6637
    INDEX = 6637
    MODEL_OFFSETS = [63, 36, 20, 187, 139, 127, 109, 19, 154, 138, 162, 108].freeze
    SALT = 85954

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
