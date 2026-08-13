# frozen_string_literal: true

module WorkloadPaths
  class Path6458
    INDEX = 6458
    MODEL_OFFSETS = [18, 120, 63, 47, 87, 7, 97, 106, 57, 131, 152, 182].freeze
    SALT = 30475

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
