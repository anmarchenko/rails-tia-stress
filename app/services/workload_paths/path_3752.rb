# frozen_string_literal: true

module WorkloadPaths
  class Path3752
    INDEX = 3752
    MODEL_OFFSETS = [29, 68, 151, 185, 99, 26].freeze
    SALT = 57766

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
