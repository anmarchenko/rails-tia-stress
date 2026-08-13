# frozen_string_literal: true

module WorkloadPaths
  class Path4048
    INDEX = 4048
    MODEL_OFFSETS = [145, 11, 33, 71, 4, 21, 47, 39, 83, 40, 109].freeze
    SALT = 61942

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
