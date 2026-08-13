# frozen_string_literal: true

module WorkloadPaths
  class Path6030
    INDEX = 6030
    MODEL_OFFSETS = [0, 29, 143].freeze
    SALT = 37055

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
