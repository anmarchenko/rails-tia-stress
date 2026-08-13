# frozen_string_literal: true

module WorkloadPaths
  class Path6338
    INDEX = 6338
    MODEL_OFFSETS = [137, 167, 132, 9, 178, 198, 65, 35, 183].freeze
    SALT = 38211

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
