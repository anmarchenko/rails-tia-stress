# frozen_string_literal: true

module WorkloadPaths
  class Path3188
    INDEX = 3188
    MODEL_OFFSETS = [126, 17, 52, 96, 108, 62, 72, 187, 53, 76, 81].freeze
    SALT = 92695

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
