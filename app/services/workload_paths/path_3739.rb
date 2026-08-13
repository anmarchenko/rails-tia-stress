# frozen_string_literal: true

module WorkloadPaths
  class Path3739
    INDEX = 3739
    MODEL_OFFSETS = [123, 138, 22, 160, 6].freeze
    SALT = 21454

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
