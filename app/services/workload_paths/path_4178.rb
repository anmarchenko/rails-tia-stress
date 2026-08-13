# frozen_string_literal: true

module WorkloadPaths
  class Path4178
    INDEX = 4178
    MODEL_OFFSETS = [101, 150, 120, 190, 40, 177, 195].freeze
    SALT = 74184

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
