# frozen_string_literal: true

module WorkloadPaths
  class Path4729
    INDEX = 4729
    MODEL_OFFSETS = [30, 155, 122, 196, 88, 7, 70, 128, 169].freeze
    SALT = 10655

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
