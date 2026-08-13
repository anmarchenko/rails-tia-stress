# frozen_string_literal: true

module WorkloadPaths
  class Path6841
    INDEX = 6841
    MODEL_OFFSETS = [89, 153, 75, 40, 23, 57, 26, 186, 82, 35, 33].freeze
    SALT = 82140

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
