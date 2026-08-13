# frozen_string_literal: true

module WorkloadPaths
  class Path6144
    INDEX = 6144
    MODEL_OFFSETS = [102, 87, 190, 60, 8, 113, 143, 68].freeze
    SALT = 23942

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
