# frozen_string_literal: true

module WorkloadPaths
  class Path5158
    INDEX = 5158
    MODEL_OFFSETS = [122, 112, 38, 73, 133, 157, 64, 129, 15, 21, 84].freeze
    SALT = 50325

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
