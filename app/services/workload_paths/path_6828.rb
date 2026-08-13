# frozen_string_literal: true

module WorkloadPaths
  class Path6828
    INDEX = 6828
    MODEL_OFFSETS = [27, 137, 143, 173, 52, 82, 130, 2, 13, 120, 123].freeze
    SALT = 14604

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
