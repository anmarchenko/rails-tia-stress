# frozen_string_literal: true

module WorkloadPaths
  class Path3751
    INDEX = 3751
    MODEL_OFFSETS = [150, 82, 166, 183, 40, 172, 33, 11].freeze
    SALT = 89949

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
