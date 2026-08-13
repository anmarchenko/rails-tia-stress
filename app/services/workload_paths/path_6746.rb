# frozen_string_literal: true

module WorkloadPaths
  class Path6746
    INDEX = 6746
    MODEL_OFFSETS = [29, 133, 54, 116, 51, 35, 132, 191, 145, 172, 182].freeze
    SALT = 62281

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
