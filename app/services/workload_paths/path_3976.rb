# frozen_string_literal: true

module WorkloadPaths
  class Path3976
    INDEX = 3976
    MODEL_OFFSETS = [109, 175, 102, 37, 126].freeze
    SALT = 70488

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
