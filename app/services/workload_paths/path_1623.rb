# frozen_string_literal: true

module WorkloadPaths
  class Path1623
    INDEX = 1623
    MODEL_OFFSETS = [131, 9, 170, 70, 101, 2, 6, 146, 22, 4].freeze
    SALT = 29648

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
