# frozen_string_literal: true

module WorkloadPaths
  class Path0868
    INDEX = 868
    MODEL_OFFSETS = [67, 118, 106, 25, 42].freeze
    SALT = 70663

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
