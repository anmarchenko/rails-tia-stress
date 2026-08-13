# frozen_string_literal: true

module WorkloadPaths
  class Path4102
    INDEX = 4102
    MODEL_OFFSETS = [118, 59, 19, 101, 122].freeze
    SALT = 67748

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
