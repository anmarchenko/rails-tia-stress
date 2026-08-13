# frozen_string_literal: true

module WorkloadPaths
  class Path2773
    INDEX = 2773
    MODEL_OFFSETS = [39, 188, 3, 29, 190, 167, 25, 172, 18, 31, 149].freeze
    SALT = 23196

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
