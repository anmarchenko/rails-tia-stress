# frozen_string_literal: true

module WorkloadPaths
  class Path0610
    INDEX = 610
    MODEL_OFFSETS = [135, 190, 103, 131, 79, 72, 20, 77, 96, 92, 9].freeze
    SALT = 39349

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
