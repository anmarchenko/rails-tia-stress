# frozen_string_literal: true

module WorkloadPaths
  class Path3498
    INDEX = 3498
    MODEL_OFFSETS = [54, 51, 151, 76, 43, 68, 101, 145, 170, 97].freeze
    SALT = 55462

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
