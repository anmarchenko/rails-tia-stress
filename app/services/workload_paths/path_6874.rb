# frozen_string_literal: true

module WorkloadPaths
  class Path6874
    INDEX = 6874
    MODEL_OFFSETS = [168, 33, 186, 155, 142, 12, 66, 73, 175, 6, 20].freeze
    SALT = 32842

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
