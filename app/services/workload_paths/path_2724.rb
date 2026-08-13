# frozen_string_literal: true

module WorkloadPaths
  class Path2724
    INDEX = 2724
    MODEL_OFFSETS = [170, 83, 123, 158, 95, 179, 20, 122, 132, 194, 164, 160].freeze
    SALT = 76508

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
