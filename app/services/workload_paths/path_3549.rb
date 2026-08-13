# frozen_string_literal: true

module WorkloadPaths
  class Path3549
    INDEX = 3549
    MODEL_OFFSETS = [158, 133, 62, 20, 190, 93, 144, 129, 148, 122, 156].freeze
    SALT = 98861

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
