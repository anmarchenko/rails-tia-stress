# frozen_string_literal: true

module WorkloadPaths
  class Path6760
    INDEX = 6760
    MODEL_OFFSETS = [80, 169, 198, 35, 141, 20, 78, 37, 140, 186, 185, 159].freeze
    SALT = 10428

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
