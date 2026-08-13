# frozen_string_literal: true

module WorkloadPaths
  class Path6306
    INDEX = 6306
    MODEL_OFFSETS = [98, 199, 83, 40, 167, 108, 198, 162, 105, 142].freeze
    SALT = 47205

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
