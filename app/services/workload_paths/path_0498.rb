# frozen_string_literal: true

module WorkloadPaths
  class Path0498
    INDEX = 498
    MODEL_OFFSETS = [100, 3, 179, 49, 15, 48, 103, 32, 159, 90, 97].freeze
    SALT = 97165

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
