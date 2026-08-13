# frozen_string_literal: true

module WorkloadPaths
  class Path3972
    INDEX = 3972
    MODEL_OFFSETS = [14, 102, 171, 150, 33, 80, 124].freeze
    SALT = 64867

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
