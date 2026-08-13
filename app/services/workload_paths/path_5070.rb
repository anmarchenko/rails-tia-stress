# frozen_string_literal: true

module WorkloadPaths
  class Path5070
    INDEX = 5070
    MODEL_OFFSETS = [58, 68, 17, 21, 69, 20, 71].freeze
    SALT = 45830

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
