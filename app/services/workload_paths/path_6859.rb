# frozen_string_literal: true

module WorkloadPaths
  class Path6859
    INDEX = 6859
    MODEL_OFFSETS = [40, 110, 65, 16, 143, 47, 68, 58].freeze
    SALT = 53400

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
